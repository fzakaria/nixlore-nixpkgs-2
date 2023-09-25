From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor pianoteq.
Date: Mon, 25 Sep 2023 06:35:44 +0000
Message-ID: <256927.c1733007095@nixpkgs.nixlore.dev>
In-Reply-To: <256927@nixpkgs.nixlore.dev>
References: <256927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256927#issuecomment-1733007095
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix.envVars = {
>   NIX_MODARTT_USERNAME = "...";
>   NIX_MODARTT_PASSWORD = "...";
> };

Yeah, no. If your entire configuration.nix is stored in /nix/store (and it is), this will be too. I can imagine making a kind of `/secrets` directory, having the credentials in a file there, and then setting `nix.settings.extra-sandbox-paths` to include that directory. But this is just a world of pain to manage.

>but you can probably use some [secret-management solution](https://nixos.wiki/wiki/Comparison_of_secret_managing_schemes) too.

As far as I gather, none of those work from _inside_ nixpkgs. I.e. building a nixpkgs package using those isn't advisable.

> Pretty much what you wrote in this PR:
> 
> environment.systemPackages = [
> ...
>   (pkgs.pianoteq.mkPianoteq rec {
>     name = "stage-8";
>     mainProgram = "Pianoteq 8 STAGE";
>     startupWMClass = "Pianoteq STAGE";
>     version = "8.1.3";
>     src = requireFile {
>       name = "pianoteq_stage_linux_v813.7z";
>       url = "https://www.modartt.com/download";
>       sha256 = "1x70hl15ql8i7g78mmhsfn5z1w5y41lxi9w8fnw779wl7dywj1a6";
>     };
>   })
> ];
> 
> We just need to put mkPianoteq and the other functions in the final set to enable this I think.

Ok, will do. Should I also drop all those hardcoded Pianoteq versions in the meanwhile? Does anyone really need or want Pianoteq 6 here?
