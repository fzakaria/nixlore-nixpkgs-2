From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Tue, 30 May 2023 18:57:09 +0000
Message-ID: <233581.c1568924034@nixpkgs.nixlore.dev>
In-Reply-To: <233581@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#issuecomment-1568924034
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, magma built, and comparing the diffs it looks like it worked!
```console
$ diff --text --minimal --ignore-all-space --side-by-side ./magma-master.log ./magma-serge.log 
acl-2.3.1              	 108.9K	  31.3M				acl-2.3.1             	 108.9K	  31.3M
attr-2.5.1             	  78.8K	  31.2M				attr-2.5.1            	  78.8K	  31.2M
bash-5.2-p15           	   1.6M	  32.7M				bash-5.2-p15          	   1.6M	  32.7M
binutils-2.40          	  28.2M	  69.8M				binutils-2.40         	  28.2M	  69.8M
binutils-2.40-lib      	   2.7M	  33.9M				binutils-2.40-lib     	   2.7M	  33.9M
binutils-wrapper-2.40  	  50.1K	  84.7M				binutils-wrapper-2.40 	  50.1K	  84.7M
blas-3                 	  53.3M	 121.1M				blas-3                	  53.3M	 121.1M
coreutils-9.1          	   1.4M	  41.1M				coreutils-9.1         	   1.4M	  41.1M
cuda_cudart-11.7.60    	   6.3M	   6.3M				cuda_cudart-11.7.60   	   6.3M	   6.3M
cuda_cupti-11.7.50     	  88.4M	  88.6M				cuda_cupti-11.7.50    	  88.4M	  88.6M
cuda_nvcc-11.7.64      	 114.8M	 395.5M			      |	cuda_nvcc-11.7.64     	 114.8M	 401.8M
cuda_nvprof-11.7.50    	   9.9M	 129.6M				cuda_nvprof-11.7.50   	   9.9M	 129.6M
cuda-native-redist-11.7	  63.0K	   2.1G			      <
expand-response-params 	  16.4K	  31.1M				expand-response-params	  16.4K	  31.1M
gcc-11.3.0             	 183.0M	 244.6M				gcc-11.3.0            	 183.0M	 244.6M
gcc-11.3.0-lib         	   7.4M	  46.3M				gcc-11.3.0-lib        	   7.4M	  46.3M
gcc-11.3.0-libgcc      	 114.3K	 114.3K				gcc-11.3.0-libgcc     	 114.3K	 114.3K
gcc-12.2.0-lib         	   7.5M	  38.8M				gcc-12.2.0-lib        	   7.5M	  38.8M
gcc-12.2.0-libgcc      	 139.3K	 139.3K				gcc-12.2.0-libgcc     	 139.3K	 139.3K
gcc-wrapper-11.3.0     	  58.6K	 280.7M				gcc-wrapper-11.3.0    	  58.6K	 280.7M
gfortran-12.2.0-lib    	  10.5M	  41.7M				gfortran-12.2.0-lib   	  10.5M	  41.7M
gfortran-12.2.0-libgcc 	 139.3K	 139.3K				gfortran-12.2.0-libgcc	 139.3K	 139.3K
glibc-2.37-8           	  28.8M	  31.1M				glibc-2.37-8          	  28.8M	  31.1M
glibc-2.37-8-bin       	   2.7M	  33.8M				glibc-2.37-8-bin      	   2.7M	  33.8M
glibc-2.37-8-dev       	   2.2M	  42.1M				glibc-2.37-8-dev      	   2.2M	  42.1M
gmp-with-cxx-6.2.1     	 729.2K	  39.5M				gmp-with-cxx-6.2.1    	 729.2K	  39.5M
gmp-with-cxx-6.2.1     	 730.4K	  39.5M				gmp-with-cxx-6.2.1    	 730.4K	  39.5M
gnugrep-3.7            	 773.1K	  32.4M				gnugrep-3.7           	 773.1K	  32.4M
isl-0.20               	   2.5M	  41.9M				isl-0.20              	   2.5M	  41.9M
libcublas-11.10.1.25   	   1.1G	   1.2G				libcublas-11.10.1.25  	   1.1G	   1.2G
libcusparse-11.7.3.50  	 488.1M	 488.2M				libcusparse-11.7.3.50 	 488.1M	 488.2M
libidn2-2.3.4          	 350.4K	   2.1M				libidn2-2.3.4         	 350.4K	   2.1M
libmpc-1.3.1           	 273.4K	  40.5M				libmpc-1.3.1          	 273.4K	  40.5M
libunistring-1.1       	   1.8M	   1.8M				libunistring-1.1      	   1.8M	   1.8M
linux-headers-6.2      	   6.1M	   6.1M				linux-headers-6.2     	   6.1M	   6.1M
magma-2.7.1            	 233.6M	   2.4G				magma-2.7.1           	 233.6M	   2.4G
mpfr-4.2.0             	 774.0K	  40.2M				mpfr-4.2.0            	 774.0K	  40.2M
openblas-0.3.21        	  26.1M	  67.8M				openblas-0.3.21       	  26.1M	  67.8M
pcre-8.45              	 514.4K	  31.6M				pcre-8.45             	 514.4K	  31.6M
							      >	setup-cuda-paths-hook 	   3.2K	 280.7M
xgcc-12.2.0-libgcc     	 139.3K	 139.3K				xgcc-12.2.0-libgcc    	 139.3K	 139.3K
zlib-1.2.13            	 129.6K	  31.2M				zlib-1.2.13           	 129.6K	  31.2M
```
I'll try to run an ML workload with the new magma just to verify it still works.
