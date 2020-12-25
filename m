From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: fix static build
Date: Fri, 25 Dec 2020 19:52:44 +0000
Message-ID: <100906.c751285686@nixpkgs.nixlore.dev>
In-Reply-To: <100906@nixpkgs.nixlore.dev>
References: <100906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100906#issuecomment-751285686
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks cross-compilation because `krb5-config` gets taken from the build platform package. `*-config` scripts are generally problematic for cross-compilation, but in this case it should work if we add host platform `kerberos.dev` to `nativeBuildInputs`, or just manually add `krb5-config` to `PATH`. This works because `krb5-config` is just a shell script.
