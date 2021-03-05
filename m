From: "kodatarule" <kodatarule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 05 Mar 2021 05:19:52 +0000
Message-ID: <102547.c791161986@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-791161986
X-GitHub-Login: kodatarule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix the issue for me, the problem was linked to pipewire-media-session and all I had to do was just comment this line in /etc/pipewire/pipewire.conf
context.exec = {
  ...
  # Line below should be commented out
  #"/usr/bin/pipewire-media-session" = { args = "" }
  ...
}

the /usr/bin/pipewire-media-session one
