From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Mon, 06 Dec 2021 23:27:25 +0000
Message-ID: <148593.c987358057@nixpkgs.nixlore.dev>
In-Reply-To: <148593@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#issuecomment-987358057
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note for other reviewers: This needs the changes from #147693 to work. It has already been merged, but still sits in staging.

If you expect a fully working setup on your SGX-capable bare-metal hardware by just setting `services.aesmd.enable = true` in your NixOS configuration, you need #147693, that's right. I, for example, also run the AESM service within a systemd-nspawn container on a non-NixOS host which uses the DCAP driver. The host binds `/dev/sgx_{enclave,provision}` to the container and, therefore, does not need kernel support for it.

This PR is certainly more useful with #147693 being part of the `master` branch but I wouldn’t say it's blocked by it.
