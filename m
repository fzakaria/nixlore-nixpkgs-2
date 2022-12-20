From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mountable folders from GNOME online accounts disappear and must be disabled and enabled to appear again
Date: Tue, 20 Dec 2022 21:01:58 +0000
Message-ID: <206970.c1360237662@nixpkgs.nixlore.dev>
In-Reply-To: <206970@nixpkgs.nixlore.dev>
References: <206970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206970#issuecomment-1360237662
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that goa-daemon crashes on resume:
```
Dec 20 21:23:29 theo org.gnome.OnlineAccounts[543942]: Rest:ERROR:../rest/rest-proxy-call.c:628:finish_call: assertion failed: (payload)
Dec 20 21:23:29 theo org.gnome.OnlineAccounts[543942]: Bail out! Rest:ERROR:../rest/rest-proxy-call.c:628:finish_call: assertion failed: (payload)
```
Likely will be fixed by https://gitlab.gnome.org/GNOME/librest/-/merge_requests/28.

I can reproduce the Control Center “freeze” upon toggling any of the `GtkSwitch`es. It is not really freezing but opening another instance of the dialogue making the original one remaining on the top inaccessible. If you [disable attaching modal dialogs in GNOME Tweaks](https://user-images.githubusercontent.com/705123/208767057-59d50f50-e2d8-4087-8747-5e07fe8ada79.png), you can move it by holding the `Super` key and dragging the dialogue, and then continue to interact with the newly opened on the bottom. Or you can press `Escape` key to close the dialog.

I would guess the dialog is opened because of this:

https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/4ddfecc79d1e5711f976ed706b79fb8f7eaee610/panels/online-accounts/cc-online-accounts-panel.c#L658
