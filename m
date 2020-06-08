From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Yggdrasil manual section
Date: Mon, 08 Jun 2020 14:14:03 +0000
Message-ID: <89209.rc436742138@nixpkgs.nixlore.dev>
In-Reply-To: <89209.patch.72333242dbcb@nixpkgs.nixlore.dev>
References: <89209@nixpkgs.nixlore.dev> <89209.patch.72333242dbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89209#discussion_r436742138
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.xml b/nixos/modules/services/networking/yggdrasil.xml
> @@ -0,0 +1,167 @@
> [...]
> +      <title>Persistent node with prefix</title>
> +      <para>
> +A node with a fixed address that announces a prefix:
> +<programlisting>
> +let
> +  address = "210:5217:69c0:9afc:1b95:b9f:8718:c3d2";
> +  prefix = "310:5217:69c0:9afc";
> +  # taken from the output of "yggdrasilctl getself".

These are great configuration examples. I think it would be helpful to explain that in order for `yggdrasilctl getself` to work, the `yggdrasil` service needs to be running with `persistentKeys = true`.  I suggest breaking this into two sections, the first to tell the user how to make a node with a persistent address and how to find out what that address is, and the second to demonstrate how to make the node advertise the address.
