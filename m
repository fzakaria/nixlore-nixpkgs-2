From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: make parse-requirements.py print the percentage of supported components
Date: Tue, 15 Jun 2021 11:15:32 +0000
Message-ID: <126930.rc651689968@nixpkgs.nixlore.dev>
In-Reply-To: <126930.patch.07731256283f@nixpkgs.nixlore.dev>
References: <126930@nixpkgs.nixlore.dev> <126930.patch.07731256283f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126930#discussion_r651689968
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/parse-requirements.py b/pkgs/servers/home-assistant/parse-requirements.py
> @@ -221,6 +221,11 @@ def main() -> None:
>          console = Console()
>          console.print(table)
>  
> +    supported_components = reduce(lambda n, c: n + (build_inputs[c][1] == []),
> +                                  components.keys(), 0)
> +    n_components = len(components)
> +    print(f"{supported_components} / {n_components} components supported, i.e."
> +          f" {supported_components / n_components:.2%}")

```suggestion
    total_components = len(components)
    print(f"{supported_components} / {total_components} components supported, i.e."
          f" {supported_components / total_components:.2%}")
```
