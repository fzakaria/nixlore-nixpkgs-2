From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Sat, 20 Jan 2024 11:08:14 +0000
Message-ID: <190129.c1902066903@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1902066903
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran a nixpkgs-review on this PR, it looks alright : 

- 7 packages built:
dotnet8Packages.aspnetcore dotnet8Packages.runtime dotnet8Packages.sdk dotnet8Packages.sdk.artifacts dotnet8Packages.sdk.packages dotnet8Packages.vmr nuget-to-nix

I can do further testing if needed (inside the nixpkgs-review shell), I however don't have enough experience with dotnet to review the PR.

EDIT: 
```
[nix-shell:~/.cache/nixpkgs-review/pr-190129/results/nuget-to-nix]$ ./bin/nuget-to-nix -h
{ fetchNuGet }: [
./bin/nuget-to-nix: line 43: cd: -h: invalid option
cd: usage: cd [-L|[-P [-e]] [-@]] [dir]

[nix-shell:~/.cache/nixpkgs-review/pr-190129/results/nuget-to-nix]$ ./bin/nuget-to-nix --help
{ fetchNuGet }: [
cd: cd [-L|[-P [-e]] [-@]] [dir]
    Change the shell working directory.
    
    Change the current directory to DIR.  The default DIR is the value of the
    HOME shell variable. If DIR is "-", it is converted to $OLDPWD.
    
    The variable CDPATH defines the search path for the directory containing
    DIR.  Alternative directory names in CDPATH are separated by a colon (:).
    A null directory name is the same as the current directory.  If DIR begins
    with a slash (/), then CDPATH is not used.
    
    If the directory is not found, and the shell option `cdable_vars' is set,
    the word is assumed to be  a variable name.  If that variable has a value,
    its value is used for DIR.
    
    Options:
      -L	force symbolic links to be followed: resolve symbolic
    		links in DIR after processing instances of `..'
      -P	use the physical directory structure without following
    		symbolic links: resolve symbolic links in DIR before
    		processing instances of `..'
      -e	if the -P option is supplied, and the current working
    		directory cannot be determined successfully, exit with
    		a non-zero status
      -@	on systems that support it, present a file with extended
    		attributes as a directory containing the file attributes
    
    The default is to follow symbolic links, as if `-L' were specified.
    `..' is processed by removing the immediately previous pathname component
    back to a slash or the beginning of DIR.
    
    Exit Status:
    Returns 0 if the directory is changed, and if $PWD is set successfully when
    -P is used; non-zero otherwise.
```
Not sure if it is normal for `nuget-to-nix` to print nix code at every command output.
Yeah the behavior is a bit weird.
