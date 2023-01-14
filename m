From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce consistent formatting in maintainer list
Date: Sat, 14 Jan 2023 23:52:51 +0000
Message-ID: <210786.rc1070456313@nixpkgs.nixlore.dev>
In-Reply-To: <210786.patch.830c584ccc3e@nixpkgs.nixlore.dev>
References: <210786@nixpkgs.nixlore.dev> <210786.patch.830c584ccc3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210786#discussion_r1070456313
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/format-maintainer-list/src/main.rs b/maintainers/scripts/format-maintainer-list/src/main.rs
> @@ -0,0 +1,153 @@
> [...]
> +    See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
> +*/"#;
> +
> +fn main() -> ExitCode {
> +    let mut list: Vec<_> = serde_json::from_slice::<HashMap<String, Maintainer>>(
> +        &Command::new("nix")
> +            .args(["eval", "--json", "-f"])
> +            .arg(env::args().nth(1).unwrap())

doesn't really matter, but why not

```suggestion
            .arg(env::args_os().nth(1).unwrap())
```
