From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd loads graphics driver too late
Date: Fri, 25 Nov 2022 13:35:37 +0000
Message-ID: <202846.c1327486581@nixpkgs.nixlore.dev>
In-Reply-To: <202846@nixpkgs.nixlore.dev>
References: <202846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202846#issuecomment-1327486581
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't udev be well prepared to handle these module load events, as it is the **Dynamic** device management daemon after all, maybe just tweaking the udev rule a bit to trigger `90-vconsole.rules` again after the module load is the right fix. Still I'm curious about the design behind all these: why we need **both** a service and a udev rule to get the console right.
