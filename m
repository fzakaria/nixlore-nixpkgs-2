From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 12 Jul 2023 09:57:21 +0000
Message-ID: <237439.rc1260930203@nixpkgs.nixlore.dev>
In-Reply-To: <237439.r1525974690@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.r1525974690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1260930203
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/named-hierarchy/reference/src/main.rs b/pkgs/test/named-hierarchy/reference/src/main.rs
> @@ -0,0 +1,146 @@
> [...]
> +    if file.extension() != Some(&OsStr::new("nix")) {
> +        return Ok(())
> +    }
> +
> +    //println!("Checking file {:?}", file);
> +
> +    if ! file.is_file() {
> +        bail!("Path {:?} is not a file", file);

```suggestion
        bail!("Path {file:?} is not a file");
```
