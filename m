From: "paulvictor" <paulvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 30 Oct 2024 13:26:51 +0000
Message-ID: <230623.c2447152924@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2447152924
X-GitHub-Login: paulvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@V3ntus Is it possible to change the location of the run directory by changing DIR defined at https://github.com/wazuh/wazuh/blob/d05909a110b4376fae657ca4b8ceb3bc6b17fe66/src/init/wazuh-server.sh#L12 ? Will that help? The shell script looks small and I can in general get the notion of what they are trying to do by glancing through it.
I would still suggest having wazuh as a systemd target and have the multiple daemons as `Parts0f` the target. Idempotency and sequential restarts can be handled this way.
