From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfabric: 1.12.0 -> 1.12.1
Date: Tue, 06 Apr 2021 09:06:35 +0000
Message-ID: <118508.r628741395@nixpkgs.nixlore.dev>
In-Reply-To: <118508@nixpkgs.nixlore.dev>
References: <118508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118508#pullrequestreview-628741395
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything compiles fine. 
But, doing a test with a real MPI program on an OmniPath equiped cluster leads to errors:
```
[...]
dahu104.176818hfp_gen1_context_open: hfi_userinit_internal: failed, trying again (3/3)     
dahu104.176818hfi_userinit_internal: assign_context command failed: Device or resource busy
dahu104.176818PSM2 can't open hfi unit: -1 (err=23)
[...]
```
I don't have the time to investigate more for now, and this issue is probably more a openmpi 4.1 issue, as our 4.0 implementation works fine.
So, I approve the change as this is a minor upgrade of the library and I keep in mind to debug openmpi4.1+libfabric later

EDIT: doing another test with a simple mpicc pinpong example works fine...

Reviewed-by: bzizou <bzizou@users.noreply.github.com>
