From: "jeholliday" <jeholliday@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: container dns not resolving
Date: Sat, 27 May 2023 21:42:09 +0000
Message-ID: <226365.c1565696237@nixpkgs.nixlore.dev>
In-Reply-To: <226365@nixpkgs.nixlore.dev>
References: <226365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226365#issuecomment-1565696237
X-GitHub-Login: jeholliday
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this issue too. I think that the DNS requests from the containers are being blocked by the firewall. For a quick solution I found that I could get DNS to work by adding `networking.firewall.trustedInterfaces = [ "podman0" ];` to my configuration. I'm not sure if there is a better long-term solution.
