From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.SQLTranslator: fix some scripts issues
Date: Wed, 04 Aug 2021 13:52:55 +0000
Message-ID: <131414.r722312542@nixpkgs.nixlore.dev>
In-Reply-To: <131414@nixpkgs.nixlore.dev>
References: <131414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131414#pullrequestreview-722312542
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, thanks for the contribution

This change adds `GD` and `GraphViz` as dependencies to this module, increasing size a bit.

```
# Before
/nix/store/bi2gmayqi56vm3yqzxr31qnmagsagdpq-perl5.34.0-SQL-Translator-1.62	   3.2M	  92.5M
# After
/nix/store/h48yyy3yfd0hyyxz4q3zwzq5nf8pwvi6-perl5.34.0-SQL-Translator-1.62         3.2M  111.3M
```

I've had a look at what other distros do: They are dependencies in [Fedora](https://src.fedoraproject.org/rpms/perl-SQL-Translator/blob/f34/f/perl-SQL-Translator.spec), recommended dependencies in [Debian](https://packages.debian.org/sid/libsql-translator-perl), but are not included in [Alpine](https://pkgs.alpinelinux.org/package/edge/community/x86/perl-sql-translator). Seems reasonable to add these dependencies.

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
