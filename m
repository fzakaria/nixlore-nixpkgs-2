From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 30 Apr 2023 13:17:49 +0000
Message-ID: <229035.c1529024271@nixpkgs.nixlore.dev>
In-Reply-To: <229035@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#issuecomment-1529024271
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi Ryan,
> 
> I just skimmed through the code. It feels like the TPM support that you just built would also be very very useful for everyone who wants to use it with the sole `run-qemu-vm` script without the test driver. What do you think about also supporting those by making the whole TPM thing and daemon launching and socket preparation a part of the qemu VM bash script? Just configuring this in the VM's NixOS configuration and then having it provided by the sole bash script would be very elegant and powerful.

Very good point. I will try to go for this change. :)
Thank you!

> 
> This way we would have support for mentioned single-vm-without-test-driver scenarios, and we could drop all of the python code changes (Users just need to "find" the socket either by convention or adding additional parameters to the machine class so they reach the vm script, we can still streamline that when we have actual test that really use it).
> 
> What do you think?

Ideally, I'd love to have it still "very automatic" like you can see it in the systemd credentials test for QEMU test infra, but I am okay with going incrementally on that!
