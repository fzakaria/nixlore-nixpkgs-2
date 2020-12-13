From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsgi: run with capabilities instead of root
Date: Sun, 13 Dec 2020 10:48:39 +0000
Message-ID: <106082.rc541898861@nixpkgs.nixlore.dev>
In-Reply-To: <106082.rc541838301@nixpkgs.nixlore.dev>
References: <106082@nixpkgs.nixlore.dev> <106082.rc541838301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106082#discussion_r541898861
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -168,6 +168,25 @@
>        <literal>/var/lib/powerdns</literal> to <literal>/run/pdns</literal>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The uWSGI server is now built with POSIX capabilities. As a consequence,

You're right: they are not a standard, but based on a POSIX draft nonetheless. Here's what the manual says:

>       No standards govern capabilities, but the Linux capability
>       implementation is based on the withdrawn POSIX.1e draft standard; see
>       ⟨https://archive.org/details/posix_1003.1e-990310⟩.

In any case, "POSIX capabilities" is the term uWSGI documentation use to refer to this:  https://uwsgi-docs.readthedocs.io/en/latest/Capabilities.html
