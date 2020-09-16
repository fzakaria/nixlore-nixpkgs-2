From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.ssh.hostKeys expects hostkey on target machine
Date: Wed, 16 Sep 2020 17:19:18 +0000
Message-ID: <98100.c693546034@nixpkgs.nixlore.dev>
In-Reply-To: <98100@nixpkgs.nixlore.dev>
References: <98100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98100#issuecomment-693546034
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing was changed here in the switch from Dropbear to OpenSSH (other than requiring a host key to be provided rather than defaulting to generating a new one each boot); I think you are most likely seeing the effects of #85418. The fallback initrd secrets support differs in behaviour in a number of ways from the flow when the bootloader natively supports it, unfortunately; see #85000, #85563.
