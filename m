From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx_psw,sgx_sdk: 2.16 -> 2.17
Date: Wed, 13 Jul 2022 12:15:51 +0000
Message-ID: <181083.c1183147522@nixpkgs.nixlore.dev>
In-Reply-To: <181083@nixpkgs.nixlore.dev>
References: <181083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181083#issuecomment-1183147522
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 



> Hmm, interesting, `aesmd` execution fails with:
> 
> ```
> aesm_service[6322]: Bundle#3 start failed: libsgx_pce_logic.so.1: cannot open shared object file: No such file or directory
> aesm_service[6322]: aesm_service: error: Fail to start service.
> ```

I *assume*, they forgot to update the `psw_install_pkg` Makefile target (the one we use) to build `libsgx_pce_logic.so`, like they did for the Debian package target: 

https://github.com/intel/linux-sgx/blob/effae6280234302a12169f89c561b96e54d80723/Makefile#L161
