From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-horizon-client crashes upon attempting to connect
Date: Tue, 16 Mar 2021 18:26:17 +0000
Message-ID: <109312.c800503319@nixpkgs.nixlore.dev>
In-Reply-To: <109312@nixpkgs.nixlore.dev>
References: <109312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109312#issuecomment-800503319
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delayed response. I've been using a lightweight VM to run vmware-horizon-client and it's been surprisingly swift actually but it'd be nice to get it working natively.
Especially since I'm now doing nixos -> arco vm -> vware horizon windows vm -> xrdp to linux vm :sweat_smile:

My WM is i3, my DE is none, I'm using picom

I've tried again and it works as long as I dont move my mouse/window focus away from the window (image below) while I enter my details, if I do it crashes
It also crashes if I click the dropdown to change the domain but it works fine if I tab to it and type it out by hand

Here's the log
```
vmware-view -s SERVER -u USERNAME -t USERNAME -q -d DOMAIN --save
Using log file /tmp/vmware-usernamehere/vmware-horizon-client-1982.log
2021-03-16 17:52:00.194+00:00: vmware-view 1982| access fail
2021-03-16 17:52:00.246+00:00: vmware-view 1982| Failed to open file “/etc/vmware/udpProxy/config”: No such file or directory
2021-03-16 17:52:00.333+00:00: vmware-view 1982| cdk_window_set_multi_monitors Invalid desktop.
2021-03-16 17:52:00.407+00:00: vmware-view 1982| CdkConnection_CheckPeerReachabilityImpl: peer reachability check returns 1 with error 0.
2021-03-16 17:52:00.407+00:00: vmware-view 1982| udpProxyLib: FECHostSocket_Specialise: failed to get desired receive bufsize: 425984, errno 115

2021-03-16 17:52:00.407+00:00: vmware-view 1982| udpProxyLib: socket 101 transition to state SYN_SENT, reason FECSocketDoConnect refCount 4

2021-03-16 17:52:00.506+00:00: vmware-view 1982| udpProxyLib: socket 101 transition to state CLOSED, reason FECSocketDoClose refCount 6

2021-03-16 17:52:00.506+00:00: vmware-view 1982| udpProxyLib: FECSocketDestroy: Destroying listen socket 101

2021-03-16 17:52:00.649+00:00: vmware-view 1982| IP protocol type is unknown: 0
2021-03-16 17:52:00.664+00:00: vmware-view 1982| IP protocol type is unknown: 0
2021-03-16 17:52:01.239+00:00: vmware-view 1982| IP protocol type is unknown: 0
# < working fine up to here
free(): invalid pointer
/nix/store/kxh0kb4yawf4wz3c2450420zmjzgqjpl-vmwareHorizonClientFiles/bin/vmware-view: line 86:  1982 Aborted                 (core dumped) "$binPath/bin/$binFile" "$@"
```
---

Additional notes:

The cli login my colleague is using is: `vmware-view -s desktop.place.name.com -u USERNAME -t USERNAME -q -d sample.something.net`

If I just use the UI the first popup is:
Username
Password

The username is always the same (USERNAME), the password here is a TOTP code

Next is:
Server (not an input)
Username
Password
Domain

Server is desktop.place.name.com
Username is the same
Password is my actual password
Domain is sample.something.net

(see censored image)

![vmware](https://user-images.githubusercontent.com/9866621/111355582-677ac600-867f-11eb-9a41-9a7eaa783583.png)

---

My issue now is the nixos native connection looks really fuzzy compared to it running within my arco openbox vm on nixos

It's not related to the crashing but I'll leave some details below, I can open a new issue for it if you'd like but the arco vm is working ok

nixos host:
![vmware_native](https://user-images.githubusercontent.com/9866621/111358332-20420480-8682-11eb-9bd1-5ce5b8b0db01.png)

arco openbox vm using libvirt on nixos host:
![vmware_withinvm](https://user-images.githubusercontent.com/9866621/111358404-351e9800-8682-11eb-8175-eedff811acb0.png)

On the VM looking at the display settings it's exactly 1920x1080 in full screen and a tiny bit less in window mode but both look fine

I have a keybind to make a window 1920x1080 in i3 and this is the resolution it's making it within the vmware connection:

![image](https://user-images.githubusercontent.com/9866621/111359152-0f45c300-8683-11eb-8b48-1e816c55e179.png)

Even including the space lost by the toolbar and my tiny border 1672x918 isn't very close to to 1920x1080

![image](https://user-images.githubusercontent.com/9866621/111359407-60ee4d80-8683-11eb-8abe-f48e157c5d17.png)

I've made sure they both use the VMWare blast H.265 decoding option

Maybe it's an i3 or me problem and it'd be fine using openbox or something
