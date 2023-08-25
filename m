From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Fri, 25 Aug 2023 12:28:25 +0000
Message-ID: <250885.rc1305598265@nixpkgs.nixlore.dev>
In-Reply-To: <250885.rc1305521718@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.rc1305521718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1305598265
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/src/eval.rs b/pkgs/test/by-name/src/eval.rs
> @@ -0,0 +1,114 @@
> [...]
> +    for package_name in &nixpkgs.package_names {
> +        let relative_package_file = structure::Nixpkgs::relative_file_for_package(package_name);
> +        let absolute_package_file = nixpkgs.path.join(&relative_package_file);
> +
> +        if let Some(attribute_info) = actual_files.get(package_name) {
> +            let is_expected_file =
> +                if let Some(call_package_file) = &attribute_info.call_package_file {
> +                    &absolute_package_file == call_package_file

tests pass with this, and to the best of my knowledge are (in this specific context) equivalent.
