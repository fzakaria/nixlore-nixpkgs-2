From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Tue, 17 Jan 2023 19:15:34 +0000
Message-ID: <210423.rc1072691860@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1069318065@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1069318065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1072691860
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +95,114 @@ let
>      # An empty string is not a valid relative path, so we need to return a `.` when we have no components
>      (if components == [] then "." else concatStringsSep "/" components);
>  
> +  # Takes a Nix path value and deconstructs it into:
> +  # - root: The filesystem root of the path, generally `/`
> +  # - components: All the path components of the path

Well, [POSIX calls it path components](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap03.html#tag_03_272), [RFC 3986 (URI) calls it segments](https://www.rfc-editor.org/rfc/rfc3986#section-3.3), though I don't think that's the same as unix paths. As for libraries:
- Python: [segments](https://docs.python.org/3/library/pathlib.html#pathlib.PurePath)
- Nodejs: [segments](https://nodejs.org/api/path.html#pathresolvepaths)
- Rust: [components](https://doc.rust-lang.org/std/path/struct.Path.html#method.components)
- C++: weakly [components](https://en.cppreference.com/w/cpp/filesystem/path/remove_filename)
- Java: [name element](https://docs.oracle.com/javase/8/docs/api/java/nio/file/Path.html#iterator--)
- Objective-C/Swift: [components](https://developer.apple.com/documentation/foundation/nsstring/1414489-pathcomponents)
- R: [components](https://www.rdocumentation.org/packages/base/versions/3.6.2/topics/normalizePath)

It looks like "segments" is more Web and URL related in general, whereas "components" is more focused on local paths. I'd say "components" should be fine here
