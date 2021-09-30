From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Thu, 30 Sep 2021 13:48:12 +0000
Message-ID: <139887.rc719425781@nixpkgs.nixlore.dev>
In-Reply-To: <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r719425781
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/clang-location.patch b/pkgs/applications/editors/rstudio/clang-location.patch
> @@ -1,25 +1,61 @@
> [...]
> +-#elif defined(__unix__)
> +-   // default set of versions
> +-   clangVersions = {
>  -      "/usr/lib/libclang.so",
>  -      "/usr/lib/llvm/libclang.so",
>  -      "/usr/lib64/libclang.so",
>  -      "/usr/lib64/llvm/libclang.so",
> -+      "@libclang.so@"

I'm not an expert here, but isn't this likely to be a fragile patch, since all the removed content will need to match exactly in the future in order for it to apply cleanly? I'm wondering it it might be safer to just patch in an early return at the top of the function instead and otherwise leave the rest of it intact? eg:
```
std::vector<std::string> systemClangVersions()
{
    return { "@libclang.so@" };
    [ other content remains unaltered ]
}
```
