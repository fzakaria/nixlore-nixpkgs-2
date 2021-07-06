From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Tue, 06 Jul 2021 15:58:37 +0000
Message-ID: <121711.c874883902@nixpkgs.nixlore.dev>
In-Reply-To: <121711@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#issuecomment-874883902
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done.

Thanks!

> Another worrying aspect is that both the config and the produced SVGs contain absolute store path of the preamble:
> 
> ```json
>   "preamble": "/nix/store/0g42vvrpxanilivh4292ky90scvs80z7-inkscape-with-extensions-1.1/share/inkscape/extensions/textext/default_packages.tex",
> ```
> 
> ```
>        ns5:preamble="/nix/store/0g42vvrpxanilivh4292ky90scvs80z7-inkscape-with-extensions-1.1/share/inkscape/extensions/textext/default_packages.tex"
> ```
> 
> Maybe we will need some code that resolves it to `default_packages.tex` on export and to the absolute path on import. And possibly upstream that.

Yeah, that can't really be portable... I haven't looked at the code, but did a quick experiment breaking the preamble in a saved file, and that didn't cause problems: I was still able to edit the file (also the tex part).
