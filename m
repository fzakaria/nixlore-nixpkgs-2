From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: 115.0.5790.170 rendering issues
Date: Tue, 15 Aug 2023 12:12:33 +0000
Message-ID: <249325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249325
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading to the latest in nixos-23.05 (720e61ed8de116eec48d6baea1d54469b536b985) which includes Chromium 115.0.5790.170, I'm now experiencing rendering issues that make chromium unusable. The decorating UI seems to behave normally but content is not shown correctly. For instance, the settings panel is unreadable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `/nix/store/mjkc72qv4a4lv7abfp8rrcvyyx7mcnnc-chromium-115.0.5790.170/bin/chromium`
2. Rendering errors should be self evident.

### Expected behavior
Normal rendering of pages and other content.

### Screenshots
![screenshot_2023-08-15_14-00-13_930223919](https://github.com/NixOS/nixpkgs/assets/122319/ebd893f0-1dfe-4a6f-bc50-314f9012ce3d)

### Additional context

If launched from a console, many errors such as the following are shown.
```
[9145:9145:0815/135810.690327:ERROR:shared_context_state.cc(78)] Skia shader compilation error
------------------------
// Vertex SKSL
#extension GL_NV_shader_noperspective_interpolation: require
uniform float4 sk_RTAdjust;in float2 position;in half4 color;noperspective out half4 vcolor_S0;void main() {// Primitive Processor QuadPerEdgeAAGeometryProcessor
vcolor_S0 = color;sk_Position = position.xy01;}
// Fragment SKSL
#extension GL_NV_shader_noperspective_interpolation: require
noperspective in half4 vcolor_S0;void main() {// Stage 0, QuadPerEdgeAAGeometryProcessor
half4 outputColor_S0;outputColor_S0 = vcolor_S0;const half4 outputCoverage_S0 = half4(1);{ // Xfer Processor: Porter Duff
sk_FragColor = outputColor_S0 * outputCoverage_S0;}}
// Vertex GLSL
#version 300 es

#extension GL_NV_shader_noperspective_interpolation : require
precision mediump float;
precision mediump sampler2D;
uniform highp vec4 sk_RTAdjust;
in highp vec2 position;
in mediump vec4 color;
noperspective out mediump vec4 vcolor_S0;
void main() {
    vcolor_S0 = color;
    gl_Position = vec4(position, 0.0, 1.0);
    gl_Position = vec4(gl_Position.xy * sk_RTAdjust.xz + gl_Position.ww * sk_RTAdjust.yw, 0.0, gl_Position.w);
}

// Fragment GLSL
#version 300 es

#extension GL_NV_shader_noperspective_interpolation : require
precision mediump float;
precision mediump sampler2D;
out mediump vec4 sk_FragColor;
noperspective in mediump vec4 vcolor_S0;
void main() {
    mediump vec4 outputColor_S0 = vcolor_S0;
    {
        sk_FragColor = outputColor_S0;
    }
}
```

### Notify maintainers

@emilylange @primeos (from git blame)

### Metadata

```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.10, NixOS, 23.05 (Stoat), 23.05.git.71aaee893a54`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-20.09pre217261.a2e06fc3423"`
 - nixpkgs: `/var/nixpkgs-channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249325
