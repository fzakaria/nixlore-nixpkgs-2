From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail, kontact: wrap external executable dependencies
Date: Mon, 01 Nov 2021 13:04:41 +0000
Message-ID: <127728.c956215217@nixpkgs.nixlore.dev>
In-Reply-To: <127728@nixpkgs.nixlore.dev>
References: <127728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127728#issuecomment-956215217
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked someone who does not know Nix packaging at all, and according to himself only has a cursory understanding of how Nix itself works. There's a number of issues touched-upon in the PR. 

He came up with the following suggestions to see what can be fixed where, and how.

## QStandardPaths::findExecutable()

[[ I'll note that the quick-and-dirty check for uses of findExecutable() also picks up tests and wrappers, but you're right that there's a couple of hundred in the codebase ]]

There are two independent topics here:

### Launching KDE Applications

This should indeed be handled through a different launcher. You could file bugs at bugs.kde.org mentioning this; the upstream triagers will probably be able to point at the right people to bother with that.

Keep in mind not every use leads to a launch: 

```
dolphin/src/settings/contextmenu/servicemenuinstaller/servicemenuinstaller.cpp
218:    const static bool konsoleAvailable = !
QStandardPaths::findExecutable("konsole").isEmpty();

dolphin/src/dolphinmainwindow.cpp
2222:        installed = !
QStandardPaths::findExecutable(QStringLiteral("kompare")).isEmpty();
```
Both of these might use a different approach .. or at least, could benefit from an abstraction to check for the presence of a KDE application. That moves your problem to the abstraction, rather than each individual call-site.

There don't seem to be **that** many cases of running a KDE application in this way, though. That makes patches submitted upstream feasible.

### Non-KDE Applications

There's a lot more of these. Consider:

```
k3b/plugins/encoder/external/k3bexternalencodercommand.cpp
34:    if( !QStandardPaths::findExecutable( "lame" ).isEmpty() ) {
56:    if( !QStandardPaths::findExecutable( "flac" ).isEmpty() ) {
79:    if( !QStandardPaths::findExecutable( "mppenc" ).isEmpty() ) {
```

Since findExecutable() uses $PATH, why would this be a problem, anyway? Surely lame is lame wherever it ends up installed, and the path to the lame executable should be in $PATH for it to be found anywhere -- that's not special to KDE applications.

If there are special considerations, then patching findExecutable() to do the right thing -- whatever that may be in the context of Nix -- seems like a better approach. There are only a very few uses of findExecutable() with explicit search-paths, those can probably be patched or ignored.


## CMake-Time executable discovery

You can use find_program() at CMake-time to .. find programs. The documentation is here:
	https://cmake.org/cmake/help/latest/command/find_program.html

Assuming you can convince CMake to find an executable, something like

```
find_program(LAME_EXECUTABLE
	NAMES lame
	...
	)
```

(and here, on Nix, you probably need to mess around to make it find anything) You get a full path back for the executable: on my machine, the value of ${LAME_EXECUTABLE} is subsequently /usr/local/bin/lame .

There are a couple of things you could do with that full path:

### C Macros on the command-line

Patch out the original name ("lame") and patch in a macro (LAME_EXECUTABLE) and then add a definition to the compile commands; something along the lines of:

```
if(NOT LAME_EXECUTABLE) # Wasn't found
	set(LAME_EXECUTABLE "lame") # Preserve default search
endif()
add_compile_definitions(LAME_EXECUTABLE="${LAME_EXECUTABLE}")
```

Then when building, I get command-lines like this:

```
/usr/bin/cc -DLAME_EXECUTABLE=\"/usr/local/bin/lame\"
```

### C Macros via a config.h

You could write a config.h.in that is processed by CMake, and then #include "config.h" in the relevant places. Write the things that you **would** pass as command-line arguments in the config.h instead.

This saves on command-line arguments, but makes the patch to the upstream source somewhat larger, because in many cases you'll need to introduce the config.h file -- along with the changes for actually changing what findExecutable() is going to look for.

### Something unbearably cool

At this point, you have a mapping: asking for "lame" should get you "/usr/local/bin/lame", so you can make a table of the mapping. If you patch findExecutable() at the Qt level, you could make it use the mapping somehow; then you don't have to patch any of the calling code, but you do have to get that table in-scope. The Qt resource system might be a way to do that, or you could play with custom ELF sections to add the table; then you end up scanning the table embedded in the executable to (re)map executable names inside findExecutable().

This probably would take the most effort, but has the lowest impact in the end on consumers (and would be a nice thing to upstream, too, although then perhaps a KDE Frameworks abstraction would be easier to wrangle).

Overall, perhaps a more extensive explanation of what-is-the-problem for not-Nixers would help drive a solution.
