From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdatachannel: init at 0.18.5
Date: Tue, 27 Jun 2023 11:31:56 +0000
Message-ID: <237099.rc1243587399@nixpkgs.nixlore.dev>
In-Reply-To: <237099.rc1243585029@nixpkgs.nixlore.dev>
References: <237099@nixpkgs.nixlore.dev> <237099.rc1243585029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237099#discussion_r1243587399
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatachannel/default.nix b/pkgs/development/libraries/libdatachannel/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +, srtp
> +, usrsctp
> +}:
> +
> +let
> +  # Use usrsctp version specified at https://github.com/paullouisageneau/libdatachannel/tree/master/deps
> +  # Older or newer usrsctp might break libdatachannel, please keep it synced with upstream.
> +  customUsrsctp = usrsctp.overrideAttrs (finalAttrs: previousAttrs: {

we can revert this If you find it more then a slight annoyance.
