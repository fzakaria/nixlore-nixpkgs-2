From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer.luksroot test failing on master (sometimes)
Date: Sun, 31 Jan 2021 19:30:49 +0000
Message-ID: <111223.c770436870@nixpkgs.nixlore.dev>
In-Reply-To: <111223@nixpkgs.nixlore.dev>
References: <111223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111223#issuecomment-770436870
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #111486, and doing `cd /tmp` before starting `nixos-test-driver` (to work around another bug where the test assumes that `vm-state-machine` is in the current directory), I was able to observe the real error:

![Screenshot from 2021-01-31 11-27-05](https://user-images.githubusercontent.com/26471/106395479-5750a500-63b7-11eb-8932-84680137a403.png)

“Not enough available memory to open a keyslot.”
