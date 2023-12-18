From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage produces wrong system paths
Date: Mon, 18 Dec 2023 15:02:43 +0000
Message-ID: <102962.c1860739032@nixpkgs.nixlore.dev>
In-Reply-To: <102962@nixpkgs.nixlore.dev>
References: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-1860739032
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this related to my #274714 ?
I'm trying to do a pip install inside the extraCommands, and its failing because of missing /etc/resolv.conf file I think.
```bash
# pip install -r requirements.txt
       > WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, 
status=None)) after connection broken by 
'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff553e010>:
 Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')'

# curl -v https://nixos.org
       last 3 log lines:
       > * Could not resolve host: nixos.org
       > * Closing connection
       > curl: (6) Could not resolve host: nixos.org
````
but if I build the image and then inside the container I run these, they work. So why is it working run-time but not build-time? and why is it that python venv is set to `/build/old_out/home/actions/venv/bin/python`?
