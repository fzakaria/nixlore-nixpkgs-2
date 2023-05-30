From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: error: value is null while a Boolean was expected
Date: Tue, 30 May 2023 09:18:34 +0000
Message-ID: <234948.c1568084056@nixpkgs.nixlore.dev>
In-Reply-To: <234948@nixpkgs.nixlore.dev>
References: <234948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234948#issuecomment-1568084056
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After further investigation i think the error originates from this commit [4431bab](https://github.com/NixOS/nixpkgs/commit/4431bab00361e3652201f1ae98d79913a36e3bc5) @figsoda

I rather think that the error originates somewhere else and this commit tries to fix it, no? If you look at the report, it states

    at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/build-support/trivial-builders/default.nix:144:35:

              143|         passAsFile = [ "text" ];
              144|         meta = lib.optionalAttrs (executable && matches != null) {
                 |                                   ^
              145|           mainProgram = lib.head matches;

The commit changes the offending line to `meta = lib.optionalAttrs (toString executable != "" && matches != null) {`.

I locally got the error `value is null while a Boolean was expected`, which is why the commit changes this to a string comparison. I don't know the result of toString on a null value though, so this might trigger further errors.
