From: "emattiza" <emattiza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.19
Date: Fri, 29 Oct 2021 01:47:09 +0000
Message-ID: <143475.c954344564@nixpkgs.nixlore.dev>
In-Reply-To: <143475@nixpkgs.nixlore.dev>
References: <143475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143475#issuecomment-954344564
X-GitHub-Login: emattiza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this had a failure in preCheck. The checkPhase uses a blackbox E2E custom go test, and hardcodes PATH along with requiring the binary to built and available locally. The program needs getent, but it's not available under hardcoded PATH unless symlink created in /bin or /usr/bin in preCheck, which it looks like it wont be allowed to do.

Is it acceptable to have `doCheck = false;` for the time being? Going to look into relaxing the PATH upstream.
