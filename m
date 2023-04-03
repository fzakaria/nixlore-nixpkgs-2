From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zabbix: Add support for zabbix v6, update v5 and v4 to latest versions
Date: Mon, 03 Apr 2023 19:19:35 +0000
Message-ID: <223592.rc1156365522@nixpkgs.nixlore.dev>
In-Reply-To: <223592.rc1151242370@nixpkgs.nixlore.dev>
References: <223592@nixpkgs.nixlore.dev> <223592.rc1151242370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223592#discussion_r1156365522
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
> @@ -1,11 +1,18 @@
>  generic: {
> +  v60 = generic {
> +    version = "6.0.14";
> +    sha256 = "sha256-YxrVl12OBxkB/cEvlGR+mV7bTBe6nRi71wLCtZPCzlg=";
> +    vendorSha256 = null;

Hello @aanderse ,
I am currently running it (zabbix v6.0.14 - server + agent) using a following overlay for almost 6 days and I haven't found any issues:

```
  nixpkgs.overlays = let
    owner = "seberm";
    branchname = "add-zabbix-6";
    pkgsReview = pkgs.fetchzip {
      url = "https://github.com/${owner}/nixpkgs/archive/${branchname}.tar.gz";
      sha256 = "sha256-k0rmgZgX+7lt8iM+LoAgdjYj3AyWk8qrB29ePn0yevQ=";
    };
  in [
    (self: super: {
      review = import pkgsReview { overlays = []; config = super.config; };
      zabbix = self.review.zabbix60;
    })
  ];
```
