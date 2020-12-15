From: "SlothOfAnarchy" <SlothOfAnarchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/clamav-unofficial-sigs: init at 7.2
Date: Tue, 15 Dec 2020 12:23:25 +0000
Message-ID: <106453.rc543297678@nixpkgs.nixlore.dev>
In-Reply-To: <106453.rc540544007@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev> <106453.rc540544007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453#discussion_r543297678
X-GitHub-Login: SlothOfAnarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/clamav-unofficial-sigs.nix b/nixos/modules/services/security/clamav-unofficial-sigs.nix
> @@ -0,0 +1,87 @@
> [...]
> +    extraConfig = mkOption {
> +      type = attrsOf str;
> +      description = "Extra key-value pairs to configure in user.conf";
> +      example = { malwarepatrol_receipt_code = "YOUR-RECEIPT-NUMBER"; };
> +      default = {};
> +    };
> +
> +    extraConfigFiles = mkOption {

Some options contain credentials of paid services and we use a shared configuration repository. Therefore we place credentials directly in files on the target host and include them, so there are no secrets in the nix config repository.
