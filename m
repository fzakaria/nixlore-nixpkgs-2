From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set up credentials: Protocol error with systemd 254
Date: Fri, 02 Feb 2024 16:29:49 +0000
Message-ID: <258371.c1924217042@nixpkgs.nixlore.dev>
In-Reply-To: <258371@nixpkgs.nixlore.dev>
References: <258371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258371#issuecomment-1924217042
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be because of `PrivateDevices=true` or similar systemd directives. The credential-backend need access to stuff like `/dev/tpm0` in some situations. Also there's just been https://github.com/systemd/systemd/pull/31197
