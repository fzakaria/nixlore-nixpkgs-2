From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Thu, 09 Feb 2023 22:39:23 +0000
Message-ID: <215170.rc1102096338@nixpkgs.nixlore.dev>
In-Reply-To: <215170.patch.fe5d8a3fb7fa@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev> <215170.patch.fe5d8a3fb7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#discussion_r1102096338
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/structorizer/default.nix b/pkgs/applications/graphics/structorizer/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    <mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
> +      <mime-type type="application/nsd">
> +             <comment xml:lang="en">Nassi-Shneiderman diagram</comment>
> +             <comment xml:lang="de">Nassi-Shneiderman-Diagramm</comment>
> +             ...
> +             <magic priority="50">
> +                    <match type="string" value='xmlns:nsd="https://structorizer.fisch.lu"'/>
> +             </magic>

`<match>` apparently requires an offset. I'm not sure whether this is even the correct use-case for the `<magic>` element. If you find another way of specifying that the file should contain `xmlns:nsd="https://structorizer.fisch.lu"`, that would be nice, but otherwise I think it's fine to remove it and rely fully on file suffix. That's what I did to get it to work.
