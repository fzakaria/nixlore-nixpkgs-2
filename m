From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Sun, 16 Apr 2023 10:28:53 +0000
Message-ID: <226346.c1510273644@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1510273644
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remembered. At first it worked because I did not use the `DynamicUser` option in the systemd service configuration. But then PR reviewer asked for a better sandbox, I added `DynamicUser` and with this configuration I didn't manually test with a second keyboard. And now I can confirm that the problem is with `DynamicUser`, it is not responding to new connected devices in runtime though restarting the service helps. If I register the service as root (uid 0) everything works fine.

@pennae you don't know what it could be related to?
