From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: init at 4.1.1
Date: Tue, 27 Apr 2021 12:04:11 +0000
Message-ID: <120761.rc621142413@nixpkgs.nixlore.dev>
In-Reply-To: <120761.rc621105073@nixpkgs.nixlore.dev>
References: <120761@nixpkgs.nixlore.dev> <120761.rc621105073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761#discussion_r621142413
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exaile/default.nix b/pkgs/applications/audio/exaile/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  ++ optional multimediaKeySupport keybinder3
> +  ++ optional musicBrainzSupport python3.pkgs.musicbrainzngs
> +  ++ optional podcastSupport python3.pkgs.feedparser
> +  ++ optional wikipediaSupport webkitgtk;
> +
> +  checkInputs = with python3.pkgs; [
> +    mox3
> +    pytest

When I do this `make test` gets run instead of pytest. Does pytestCheckHook actually work on non-python builders?

Would it be an improvement over what I currently have to do:

```nix
checkPhase = ''
  runHook preCheck
  runHook pytestCheckHook
  runHook postCheck
''
```
?
