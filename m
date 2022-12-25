From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mathematica: Allow overriding src directly.
Date: Sun, 25 Dec 2022 11:04:14 +0000
Message-ID: <207087.c1364663378@nixpkgs.nixlore.dev>
In-Reply-To: <207087@nixpkgs.nixlore.dev>
References: <207087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207087#issuecomment-1364663378
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I had the same issue, I used the following workaround (which feels hacky):
> 
> ```nix
> (mathematica.overrideAttrs (oldAttrs: {
>   src = pkgs.requireFile {
>     name = "Mathematica_a.b.c_LINUX.sh";
>     sha256 = "sha256-blablabla";
>     message = "No Mathematica_a.b.c_LINUX.sh file found in the store";
>   };
> }))
> ```
> 
> An override like the one this PR suggests would've been useful and saved me some time.
> 
> The file without the `BNDL` excludes the documentation, meaning Mathematica will open the browser whenever you try to access any docs. It seems to work fine otherwise, so maybe the non-BNDL source files and hashes could be added to the known source files?

Good idea, I'll add another version since 13.2.0.
