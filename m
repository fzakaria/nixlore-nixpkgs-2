From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/doc: Convert more articles to CommonMark
Date: Sun, 12 Sep 2021 02:00:47 +0000
Message-ID: <137082.rc706728673@nixpkgs.nixlore.dev>
In-Reply-To: <137082.rc706646782@nixpkgs.nixlore.dev>
References: <137082@nixpkgs.nixlore.dev> <137082.rc706646782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137082#discussion_r706728673
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -0,0 +1,479 @@
> [...]
> +You can safely ignore `parted`\'s informational message about needing to
> +update /etc/fstab.
> +:::
> +
> +1.  Create a *GPT* partition table.
> +
> +    ```ShellSession
> +    # parted /dev/sda -- mklabel gpt

Commands prefixed with `#` can tell readers the command have to be run as root. I will prefer not changing this or change all `# foo` to `$ sudo foo` in `nixos/doc/manual` when it is a command. In fact, before I know `ShellSession`, I commonly use `plain` in this case as I don't think a single shell command needs highlighting, but sadly with pandoc both `plain` and `ShellSession` will be converted to `<programlisting></programlisting>` in docbook and highlight.js is still adding highlight for these content.
