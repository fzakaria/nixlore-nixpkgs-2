From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Wed, 12 Jul 2023 21:31:37 +0000
Message-ID: <235024.c1633239330@nixpkgs.nixlore.dev>
In-Reply-To: <235024@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#issuecomment-1633239330
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae 

> In addition to the comments I'd like to see a `nixpkgs-review` result to see if this would cause unrelated rebuilds due to `jsoncpp`/`libevent` package changes. It shouldn't because the changes are all gated by parameters but its best to check.

```
4 packages marked as broken and skipped:
python310Packages.caffeWithCuda python310Packages.theanoWithCuda python311Packages.theanoWithCuda truecrack-cuda

8 packages failed to build:
cudaPackages.tensorrt cudaPackages.tensorrt_8_5_1 cudaPackages.tensorrt_8_5_2 cudaPackages.tensorrt_8_6_0 katagoTensorRT python310Packages.tensorflowWithCuda python310Packages.tensorrt python311Packages.tensorrt

34 packages built:
caffeWithCuda colmapWithCuda cudaPackages.cuda-samples cudaPackages.cudatoolkit cudaPackages.cutensor dcgm forge gpu-burn gpu-screen-recorder gpu-screen-recorder-gtk gromacsCudaMpi gwe hip-nvidia katagoWithCuda librealsenseWithCuda nvtop nvtop-nvidia prometheus-dcgm-exporter python310Packages.cupy python310Packages.jaxlibWithCuda python310Packages.numbaWithCuda python310Packages.pycuda python310Packages.pynvml python310Packages.pyrealsense2WithCuda python310Packages.torchWithCuda python311Packages.caffeWithCuda python311Packages.cupy python311Packages.jaxlibWithCuda python311Packages.pycuda python311Packages.pynvml python311Packages.pyrealsense2WithCuda tclap_1_4 xgboostWithCuda xpraWithNvenc
```

All the tensorrt failures are due to the fact that...
```
To use the TensorRT derivation, you must join the NVIDIA Developer Program...
```
