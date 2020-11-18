From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 01:09:12 +0000
Message-ID: <101127.rc525629047@nixpkgs.nixlore.dev>
In-Reply-To: <101127.patch.2c5da347472f@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.patch.2c5da347472f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525629047
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -172,6 +188,18 @@
>        please note that your non-root pools will now be forcibly imported.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     <option>users.defaultUserShell</option> has been renamed to
> +     <link linkend="opt-users.defaults.shell">users.defaults.shell</link>.
> +    </para>

(Unless I'm mistaken, not tested yet)

In addition, the value must now be set to a package.

* * *

The previous implementation used:

```
      type = types.either types.path types.shellPackage;
```

While now it only uses `types.shellPackage`.

The documentation stated:

> This option defines the default shell assigned to user accounts. This can be either a full system path or a shell package.
> 
> This must not be a store path, since the path is used outside the store (in particular in /etc/passwd).
