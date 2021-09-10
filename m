From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Fri, 10 Sep 2021 13:21:57 +0000
Message-ID: <135789.rc706176407@nixpkgs.nixlore.dev>
In-Reply-To: <135789@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#discussion_r706176407
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/customRequireFile.nix b/pkgs/applications/networking/cisco-packet-tracer/customRequireFile.nix
> @@ -0,0 +1,18 @@
> [...]
> +
> +{ filename
> +, version
> +, sha256
> +}: requireFile {
> +  name = filename;
> +  message = ''
> +    Unfortunately, we cannot download the file ${filename} automatically.

Suggestion:
```
The file '${filename}', version ${version}, is manually downloaded.
You may download it from https://www.netacad.com (or from other sources).

Once downloaded, check the hash:
    sha256sum ${filename}
It should be: ${sha256}

Import it to your nix-store executing the command:
    nix-store --add-fixed sha256 ${filename}

Try to install the package again.
```
