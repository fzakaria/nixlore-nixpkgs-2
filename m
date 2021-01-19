From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCPD service times out multiple times during boot, postponing it by more than a minute
Date: Tue, 19 Jan 2021 15:19:58 +0000
Message-ID: <109839.c762910962@nixpkgs.nixlore.dev>
In-Reply-To: <109839@nixpkgs.nixlore.dev>
References: <109839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109839#issuecomment-762910962
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, it did solve the problem, thank you very much!
> 
> Should I look into how the default installer's auto-generated config file handles the issue? Is there a possibility for a bug there (like in my case, would it still generate wlp3s0?)

It will generate that line based on the names of the interface the system sees when booting from the install medium. Since the installer doesn't use `iwd` by default, the interface will be different (there is a fundamental difference in naming between the `iwd` setup and the `wpa_supplicant` one). Not sure what the right thing to do is here, since this can not easily be abstracted away I think.
