From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflowWithCuda fails to detect GPU
Date: Fri, 18 Jun 2021 16:02:21 +0000
Message-ID: <127329.c864137393@nixpkgs.nixlore.dev>
In-Reply-To: <127329@nixpkgs.nixlore.dev>
References: <127329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127329#issuecomment-864137393
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I tried making it available through `LD_LIBRARY_PATH` but still running into issues:

```ShellSession
$ echo $LD_LIBRARY_PATH
/usr/local/cuda-10.1/lib64/
$ cd nixpkgs
$ ./result/bin/python3
Python 3.8.9 (default, Apr  2 2021, 11:20:07) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import tensorflow as tf
2021-06-18 23:18:52.734937: I tensorflow/stream_executor/platform/default/dso_loader.cc:49] Successfully opened dynamic library libcudart.so.11.0
>>> print("Num GPUs Available: ", len(tf.config.list_physical_devices('GPU')))
2021-06-18 23:18:55.258709: I tensorflow/compiler/jit/xla_cpu_device.cc:41] Not creating XLA devices, tf_xla_enable_xla_devices not set
2021-06-18 23:18:55.259030: W tensorflow/stream_executor/platform/default/dso_loader.cc:60] Could not load dynamic library 'libcuda.so.1'; dlerror: libcuda.so.1: cannot open shared object file: No such file or directory; LD_LIBRARY_PATH: /usr/local/cuda-10.1/lib64
2021-06-18 23:18:55.259058: W tensorflow/stream_executor/cuda/cuda_driver.cc:326] failed call to cuInit: UNKNOWN ERROR (303)
2021-06-18 23:18:55.259093: I tensorflow/stream_executor/cuda/cuda_diagnostics.cc:169] retrieving CUDA diagnostic information for host: video-analytics-0002
2021-06-18 23:18:55.259104: I tensorflow/stream_executor/cuda/cuda_diagnostics.cc:176] hostname: video-analytics-0002
2021-06-18 23:18:55.259190: I tensorflow/stream_executor/cuda/cuda_diagnostics.cc:200] libcuda reported version is: Not found: was unable to find libcuda.so DSO loaded into this program
2021-06-18 23:18:55.259241: I tensorflow/stream_executor/cuda/cuda_diagnostics.cc:204] kernel reported version is: 418.39.0
Num GPUs Available:  0
>>> 
$ ls /usr/local/cuda-10.1/lib64
libaccinj64.so		libcufft_static_nocallback.a  libcusolver_static.a	libnppicc.so.10		libnppig.so.10	      libnppitc.so.10	      libnvrtc-builtins.so.10.1
libaccinj64.so.10.1	libcufftw.so		      libcusparse.so		libnppicc.so.10.1.105	libnppig.so.10.1.105   libnppitc.so.10.1.105   libnvrtc-builtins.so.10.1.105
libaccinj64.so.10.1.105  libcufftw.so.10	      libcusparse.so.10	libnppicc_static.a	libnppig_static.a      libnppitc_static.a      libnvrtc.so
libcudadevrt.a		libcufftw.so.10.1.105	      libcusparse.so.10.1.105	libnppicom.so		libnppim.so	      libnpps.so	      libnvrtc.so.10.1
libcudart.so		libcufftw_static.a	      libcusparse_static.a	libnppicom.so.10	libnppim.so.10	      libnpps.so.10	      libnvrtc.so.10.1.105
libcudart.so.10.1	libcuinj64.so		      liblapack_static.a	libnppicom.so.10.1.105	libnppim.so.10.1.105   libnpps.so.10.1.105     libnvToolsExt.so
libcudart.so.10.1.105	libcuinj64.so.10.1	      libmetis_static.a	libnppicom_static.a	libnppim_static.a      libnpps_static.a        libnvToolsExt.so.1
libcudart_static.a	libcuinj64.so.10.1.105        libnppc.so		libnppidei.so		libnppist.so	      libnvgraph.so	      libnvToolsExt.so.1.0.0
libcudnn.so		libculibos.a		      libnppc.so.10		libnppidei.so.10	libnppist.so.10        libnvgraph.so.10        libOpenCL.so
libcudnn.so.7		libcurand.so		      libnppc.so.10.1.105	libnppidei.so.10.1.105	libnppist.so.10.1.105  libnvgraph.so.10.1.105  libOpenCL.so.1
libcudnn.so.7.6.0	libcurand.so.10	      libnppc_static.a		libnppidei_static.a	libnppist_static.a     libnvgraph_static.a     libOpenCL.so.1.1
libcudnn_static.a	libcurand.so.10.1.105	      libnppial.so		libnppif.so		libnppisu.so	      libnvjpeg.so	      stubs
libcufft.so		libcurand_static.a	      libnppial.so.10		libnppif.so.10		libnppisu.so.10        libnvjpeg.so.10
libcufft.so.10		libcusolver.so		      libnppial.so.10.1.105	libnppif.so.10.1.105	libnppisu.so.10.1.105  libnvjpeg.so.10.1.105
libcufft.so.10.1.105	libcusolver.so.10	      libnppial_static.a	libnppif_static.a	libnppisu_static.a     libnvjpeg_static.a
libcufft_static.a	libcusolver.so.10.1.105       libnppicc.so		libnppig.so		libnppitc.so	      libnvrtc-builtins.so
```
