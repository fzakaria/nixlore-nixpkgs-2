From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-version: output configurationRevision
Date: Thu, 22 Dec 2022 15:17:17 +0000
Message-ID: <161237.rc1055567852@nixpkgs.nixlore.dev>
In-Reply-To: <161237.patch.c09f6c3db020@nixpkgs.nixlore.dev>
References: <161237@nixpkgs.nixlore.dev> <161237.patch.c09f6c3db020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161237#discussion_r1055567852
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-version.xml b/nixos/doc/manual/man-nixos-version.xml
> @@ -118,6 +122,23 @@
> [...]
> +    <term>
> +     <option>--configuration-revision</option>
> +    </term>
> +    <listitem>
> +     <para>
> +      Show the configuration revision if available. This could be the full SHA1
> +      hash of the Git commit of the system flake, if you add
> +      <screen>{ system.configurationRevision = if self ? rev then self.rev else "dirty"; }</screen>

```suggestion
      <screen>{ system.configurationRevision = self.rev or "dirty"; }</screen>
```
