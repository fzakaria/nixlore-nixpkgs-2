From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Sun, 10 Oct 2021 00:08:59 +0000
Message-ID: <112046.c939379809@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-939379809
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact that's something neat to adapt, going to try it :)

In the functional part, it seems that it is not enough to just install it, you also need to apply the `path/to/net.downloadhelper.coapp install --user` part, which at least is recognized by the extension, but provides an error with no description of what to do or what caused it:

![image](https://user-images.githubusercontent.com/8378365/136676832-9143db65-9c83-42e7-a834-ae4e5b5673a3.png)

EDIT: Nevermind, it works. Weirdly, it took a while, but now it says it recognized it.

![image](https://user-images.githubusercontent.com/8378365/136677041-957b8d6b-39f5-46fe-b100-599b3faa0bd8.png)

So the preferred situation would be just installing this and making it work as expected, instead of running that extra install step. And this is where I am not sure how NixOS masks the /usr and /etc directories where the [Native Messaging Hosts directories](https://github.com/mi-g/vdhcoapp/blob/6ebd8aec69d40ad460481699a7ee23ed28d15928/app/native-autoinstall.js#L184) are located.
