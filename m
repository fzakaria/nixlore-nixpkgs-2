From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-viewer: init at 2.26
Date: Wed, 15 Mar 2023 15:48:12 +0000
Message-ID: <221178.c1470287947@nixpkgs.nixlore.dev>
In-Reply-To: <221178@nixpkgs.nixlore.dev>
References: <221178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221178#issuecomment-1470287947
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I tried combining all of your suggestions:
```nix
  postFixup = ''
    rm $out/bin/gpu-viewer
    chmod +x "$out/share/gpu-viewer/Files/GPUViewer.py"
    makeWrapper "$out/share/gpu-viewer/Files/GPUViewer.py" $out/bin/gpu-viewer \
      --prefix PATH : "${lib.makeBinPath [ clinfo glxinfo lsb-release vdpauinfo vulkan-tools ]}" \
      --chdir "$out/share/gpu-viewer/Files" \
      ''${makeWrapperArgs[@]} \
      ''${gappsWrapperArgs[@]}
  '';
```

However, it doesn't work: the process exits with 255.
