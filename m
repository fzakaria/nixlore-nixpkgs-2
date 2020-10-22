From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Thu, 22 Oct 2020 15:23:33 +0000
Message-ID: <100660.rc510251221@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc510157878@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc510157878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510251221
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +
> +### CLASSPATH
> +
> +We will read the Maven repository and flatten it to a single list. This list will then be concatenated with the _CLASSPATH_ separator to create the full classpath.
> +
> +We make sure to provide this classpath to the _makeWrapper_.
> +
> +> readTree may be soon availble in nixpkgs via https://github.com/NixOS/nixpkgs/pull/101096

Merged, but should not be used for this. It creates an unnecessary IFD dependency. The same logic can be implemented in bash, where it won't cause evaluation to wait for a build, among other (usually small) issues.
