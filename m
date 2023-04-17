From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant won't start
Date: Mon, 17 Apr 2023 20:06:55 +0000
Message-ID: <129425.c1512011542@nixpkgs.nixlore.dev>
In-Reply-To: <129425@nixpkgs.nixlore.dev>
References: <129425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129425#issuecomment-1512011542
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the hass systemd script never sets up a pythonpath
```
systemctl show --property=PYTHONPATH home-assistant.service 
```
it looks like it wraps everything instead. I take it that because of that the popen call will fail
