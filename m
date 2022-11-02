From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Wed, 02 Nov 2022 14:34:01 +0000
Message-ID: <199024.c1300542146@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-1300542146
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, synchronization seems to be enabled for all outputs after I enable reverse prime: 

```
[I] moritz@mopad ~/P/helm-bibtex (master)> xrandr --setprovideroutputsource NVIDIA-G0 modesetting
[I] moritz@mopad ~/P/helm-bibtex (master)> xrandr --prop | ag sync
        PRIME Synchronization: 1
        PRIME Synchronization: 1
        PRIME Synchronization: 1
        PRIME Synchronization: 1
        PRIME Synchronization: 1
        PRIME Synchronization: 1
        PRIME Synchronization: 1
        PRIME Synchronization: 1
        PRIME Synchronization: 1
```

Furthermore, NVIDIA-G0 (corresponding to ID=1) is the only value I can provide to setprovideroutputsource.


```
[I] moritz@mopad ~/P/helm-bibtex (master)> xrandr --listproviders
Providers: number : 2
Provider 0: id: 0x49 cap: 0xf, Source Output, Sink Output, Source Offload, Sink Offload crtcs: 4 outputs: 6 associated providers: 1 name:modesetting
Provider 1: id: 0x24e cap: 0x2, Sink Output crtcs: 4 outputs: 9 associated providers: 1 name:NVIDIA-G0
[I] moritz@mopad ~/P/helm-bibtex (master) [1]> xrandr --setprovideroutputsource 0 modesetting
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  140 (RANDR)
  Minor opcode of failed request:  35 (RRSetProviderOutputSource)
  Value in failed request:  0x49
  Serial number of failed request:  16
  Current serial number in output stream:  17
[I] moritz@mopad ~/P/helm-bibtex (master) [1]> xrandr --setprovideroutputsource 1 modesetting
[I] moritz@mopad ~/P/helm-bibtex (master)> xrandr --setprovideroutputsource 2 modesetting
Could not find provider with index 2
```
