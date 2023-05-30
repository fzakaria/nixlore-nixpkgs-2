From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coding-conventions: include the preceding upstream version
Date: Tue, 30 May 2023 22:32:02 +0000
Message-ID: <234201.rc1210888250@nixpkgs.nixlore.dev>
In-Reply-To: <234201.patch.5b90f7a6a942@nixpkgs.nixlore.dev>
References: <234201@nixpkgs.nixlore.dev> <234201.patch.5b90f7a6a942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234201#discussion_r1210888250
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -220,7 +220,7 @@ There are a few naming guidelines:
>  
>  - The `version` attribute _must_ start with a digit e.g`"0.3.1rc2".
>  
> -- If a package is not a release but a commit from a repository, then the `version` attribute _must_ be the date of that (fetched) commit. The date _must_ be in `"unstable-YYYY-MM-DD"` format.
> +- If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest _preceding_ version number assigned by upstream, followed by `-unstable-` and the date of the (fetched) commit. The date _must_ be in `"YYYY-MM-DD"` format. E.g. if upstream project `foo` is working on version `2.3` after releasing `2.2`, a commit authored on March 15, 2022 would get `version` of `2.2-unstable-2022-03-15`.

```suggestion
- If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the _latest_ release version number assigned by upstream, followed by `-unstable-` and the date of the commit.
  The date _must_ be in `YYYY-MM-DD` format.
  
  Example: Given a project had its latest release `2.2` in November 2021, a commit authored on March 15, 2022 would have `version = "2.2-unstable-2022-03-15"`.
```

The term "preceding" confuses me, it reads like the one before the latest.

I think this can be worded more concisely without losing information. Also I strongly suggest avoiding long blobs of text for reference documentation where the content is essentially a list. It's harder to parse, and it's being scanned rather than read by users anyway. Setting off examples with white space also helps with that.
