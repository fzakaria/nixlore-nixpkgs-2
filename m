From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin-language-server: init at 0.7.0
Date: Fri, 27 Nov 2020 02:58:00 +0000
Message-ID: <105110.c734599977@nixpkgs.nixlore.dev>
In-Reply-To: <105110@nixpkgs.nixlore.dev>
References: <105110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105110#issuecomment-734599977
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few comments:

* (tiny nit) 2-space indentation is more common in nixpkgs :)
* For open-source packages we prefer to have them built from source rather than using binary releases; #17342 tracks making this sort of thing easier in nixpkgs. #72306 is an example of doing it "by hand", which is another option. It might not be worth doing in this situation at the moment, though (I'm sort of 50/50 on this because fixed-output derivations are a pain)
* The ./bin/kotlin-language-server doesn't run "alone" (it expects java to be on the PATH already) which means your `buildInputs` isn't really going to help - it isn't actually used in building your package. You should probably *remove* the buildInputs line, add "makeWrapper" to nativeBuildInputs, and add to your installPhase:
```
    wrapProgram $out/bin/kotlin-language-server \
      --prefix PATH : ${jre}/bin
```

Some Git advice for splitting: my advice here is probably to carefully recommit things. If you're using the CLI, the best way (in my opinion, other people will have different advice) is to:
```
$ git reset --soft HEAD^
# You've now removed the last commit, but the changes are still in the index ready to commit, so commit the maintainer-list first:
$ git commit maintainers/maintainer-list.nix
# ...write a commit message for the maintainer-list.nix file
$ git commit
# ...write a commit message for the rest of the files
$ git push --force-with-lease
# and you're done!
```
