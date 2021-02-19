From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cm-rgb: add pysensors and lm_sensors
Date: Fri, 19 Feb 2021 17:11:33 +0000
Message-ID: <113700.rc579341237@nixpkgs.nixlore.dev>
In-Reply-To: <113700.patch.a48cf376e1b0@nixpkgs.nixlore.dev>
References: <113700@nixpkgs.nixlore.dev> <113700.patch.a48cf376e1b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113700#discussion_r579341237
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/cm-rgb/default.nix b/pkgs/tools/system/cm-rgb/default.nix
> @@ -32,8 +34,10 @@ buildPythonApplication rec {
>    propagatedBuildInputs = [
>      click
>      hidapi
> +    lm_sensors
>      psutil
>      pygobject3
> +    pysensors

Are you sure that this is necessary? All the temperature options work fine here. E.g.:

```
cm-rgb-monitor --list-temp-sources
Available sensors:
nvme/Composite  ->  40.85
k10temp/Tctl  ->  70.25
k10temp/Tdie  ->  70.25
k10temp/Tccd1  ->  68.5
Available fan speed sensors for mirage:
```

`temp-source` and `show-temp` also work fine.

From a quick glance of the cm-rgb source, I could also not find a reference to PySensors. They seem to be using `psutil` for everything.
