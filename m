From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 01:41:01 +0000
Message-ID: <101127.rc525639407@nixpkgs.nixlore.dev>
In-Reply-To: <101127.rc525629047@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.rc525629047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525639407
X-GitHub-Login: deviant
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

This one's intentional. I added some [fairly elaborate backcompat code](https://github.com/NixOS/nixpkgs/pull/101127/commits/66071448860f56e9461d4ce10e8dbe3e38ad293a#diff-e9c7b883f114501b3e493bb2690f3ea51606a925cb91c50da0d7db0ab7992568R49-R63) to take care of the most common cases, and the description explains how to change the path if that isn't enough. The reason why this was even an `either` in the first place was actually due to [further backcompat](https://github.com/NixOS/nixpkgs/commit/2974b6f4c8224ab1097e9386d6b3a0d570f95531) — hopefully 4 years is enough time for it to be reasonable to remove after. Additionally, it's less of a problem restricting the type slightly here, since people will have to update their configs after this change regardless.
