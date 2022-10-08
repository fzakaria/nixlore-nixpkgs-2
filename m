From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: overwatch 2 - Nvidia X Error: Overflow with BadValue (MIT-SHM).
Date: Sat, 08 Oct 2022 21:07:08 +0000
Message-ID: <195126.c1272397669@nixpkgs.nixlore.dev>
In-Reply-To: <195126@nixpkgs.nixlore.dev>
References: <195126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195126#issuecomment-1272397669
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running with the default wine-staging included in nix, i get
```console
Start monitoring process.
gamemodeauto: 
ntlm_auth: /home/sofi/.local/share/lutris/runtime/Ubuntu-18.04-x86_64/libjansson.so.4: no version information available (required by /nix/store/1wn862qvv09ivc0mfzv2zhx8zqwfx3q9-samba-4.15.9/lib/samba/libcommon-auth-samba4.so)
ntlm_auth: /home/sofi/.local/share/lutris/runtime/Ubuntu-18.04-x86_64/libjansson.so.4: no version information available (required by /nix/store/1wn862qvv09ivc0mfzv2zhx8zqwfx3q9-samba-4.15.9/lib/samba/libcommon-auth-samba4.so)
ntlm_auth: /home/sofi/.local/share/lutris/runtime/Ubuntu-18.04-x86_64/libjansson.so.4: no version information available (required by /nix/store/1wn862qvv09ivc0mfzv2zhx8zqwfx3q9-samba-4.15.9/lib/samba/libcommon-auth-samba4.so)
ntlm_auth: /home/sofi/.local/share/lutris/runtime/Ubuntu-18.04-x86_64/libjansson.so.4: no version information available (required by /nix/store/1wn862qvv09ivc0mfzv2zhx8zqwfx3q9-samba-4.15.9/lib/samba/libcommon-auth-samba4.so)
[1008/230127.995:ERROR:network_change_notifier_win.cc(142)] WSALookupServiceBegin failed with: 0
ntlm_auth: /home/sofi/.local/share/lutris/runtime/Ubuntu-18.04-x86_64/libjansson.so.4: no version information available (required by /nix/store/1wn862qvv09ivc0mfzv2zhx8zqwfx3q9-samba-4.15.9/lib/samba/libcommon-auth-samba4.so)
ntlm_auth: /home/sofi/.local/share/lutris/runtime/Ubuntu-18.04-x86_64/libjansson.so.4: no version information available (required by /nix/store/1wn862qvv09ivc0mfzv2zhx8zqwfx3q9-samba-4.15.9/lib/samba/libcommon-auth-samba4.so)
[1008/230128.684:ERROR:dxva_video_decode_accelerator_win.cc(1397)] DXVAVDA fatal error: could not LoadLibrary: msmpeg2vdec.dll: Module not found. (0x7E)
[1008/230128.685:ERROR:dxva_video_decode_accelerator_win.cc(1405)] DXVAVDA fatal error: could not LoadLibrary: msvproc.dll: Module not found. (0x7E)
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  130 (MIT-SHM)
  Minor opcode of failed request:  3 (X_ShmPutImage)
  Value in failed request:  0x180
  Serial number of failed request:  3992
  Current serial number in output stream:  4002
Initial process has exited (return code: 0)
Monitored process exited.
Exit with return code 0
2022-10-08 23:01:51,519: Game still running (state: running)
2022-10-08 23:01:51,519: Stopping Blizzard Battle.net (wine)
```

Same also happens with `wine-tkg-staging-fsync-git-7.18.r4`.

This however seems common, and why `caffe-7.18` gets recommended. https://www.reddit.com/r/linux_gaming/comments/xvms2v/overwatch_2_how_to_help/ir24fxu/
