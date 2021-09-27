From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: Support secure config file
Date: Mon, 27 Sep 2021 21:01:16 +0000
Message-ID: <107323.c928275387@nixpkgs.nixlore.dev>
In-Reply-To: <107323@nixpkgs.nixlore.dev>
References: <107323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107323#issuecomment-928275387
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOps' approach of using systemd units to indicate the availability of secrets provides more flexibility. For instance it supports secrets in ram / tmpfs and rebooting, losing the secrets. If persistent storage of secrets is chosen, installation during activation seems more robust. They're not incompatible though. The module can both provide the systemd units for the secrets and try to install the secrets during activation for the cases where that works.
@rnhmjoj's module only supports installation during activation.
