From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Safe and readable ExecStart for systemd proposal
Date: Sun, 09 Jan 2022 12:32:08 +0000
Message-ID: <154123.c1008289001@nixpkgs.nixlore.dev>
In-Reply-To: <154123@nixpkgs.nixlore.dev>
References: <154123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154123#issuecomment-1008289001
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about this:

systemd.services gains new attributes `{start,preStart,postStart,reload,stop,postStop}Commands`. type for each is list of a new submodule type:
 - `argv0: nullOr string = null`, equivalent to setting the `@` prefix and inserting a first argument when not null
 - `mayFail: bool = false`, equivalent to the `-` command prefix
 - `unrestricted: nullOr (oneOf [ "full" "credentials" ]) = null`, equivalent to `+` and `!` respectively.
 - `exe: string`
 - `args: listOf (oneOf [ int float string expansion ]) = [ ]`, where the strings are escaped before being inserted into the file. `expansion` could be an attrset type that allows either a single `env` attr to expand an env var, or a single `substitute` attr to expand a complete string by systemd's rules. (the distinction is useful because systemd expand `$FOO` and `${FOO}` differently, and when expanding env vars we usually want `${FOO}` everywhere)

the  `!!` command prefix is out of scope because all our kernels support ambient capabilities. clearing an `Exec*` directive from the commands is also out of scope for now, but could be done later when the first entry of a command list is `{ }`. scripts could be supported by providing another attr `script` that is mutually exclusive with `exe` but retains the `args` list to get expanded `%something`s into the script.

*Commands attrs are mutually exclusive with their corresponding script counterparts.
