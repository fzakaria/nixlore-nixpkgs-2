From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Tue, 20 Aug 2024 16:10:01 +0000
Message-ID: <130882.c2299228365@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-2299228365
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that kernels `6.6.37+` seem to break audio again.

This seems closely related to https://github.com/NixOS/nixpkgs/issues/330685, but none of the patches suggested in the thread seem to work on this particular machine.

Relevant logs on kernel versions > `6.6.37`:
```
Aug 20 11:18:41 flexbox kernel: sof_sdw sof_sdw: ASoC: topology: add_route failed: -22
Aug 20 11:18:41 flexbox kernel: sof_sdw sof_sdw: ASoC: topology: could not load header: -22
Aug 20 11:18:41 flexbox kernel: sof-audio-pci-intel-cnl 0000:00:1f.3: error: tplg component load failed -22
Aug 20 11:18:41 flexbox kernel: sof-audio-pci-intel-cnl 0000:00:1f.3: error: failed to load DSP topology -22
Aug 20 11:18:41 flexbox kernel: sof-audio-pci-intel-cnl 0000:00:1f.3: ASoC: error at snd_soc_component_probe on 0000:00:1f.3: -22
Aug 20 11:18:41 flexbox kernel: sof_sdw sof_sdw: ASoC: failed to instantiate card -22
Aug 20 11:18:41 flexbox kernel: sof_sdw sof_sdw: snd_soc_register_card failed -22
Aug 20 11:18:41 flexbox kernel: sof_sdw: probe of sof_sdw failed with error -22
```
