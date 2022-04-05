From: "neurolabusc" <neurolabusc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Tue, 05 Apr 2022 20:27:55 +0000
Message-ID: <165477.c1089303442@nixpkgs.nixlore.dev>
In-Reply-To: <165477@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#issuecomment-1089303442
X-GitHub-Login: neurolabusc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. It is worth noting that if you use cmake you can use `cmake -LA` to list options, which reveals how to turn on and off specific features, such as building the batch version. The suggested options are `-DZLIB_IMPLEMENTATION=Cloudflare -DUSE_JPEGLS=ON -DUSE_OPENJPEG=ON` The zlib library alternatives are miniz, system or Cloudflare. For JPEG 2000, I would use OpenJPEG instead of Jasper as the latter has known issues with some 16-bit images. 

```
BATCH_VERSION:BOOL=OFF
USE_JASPER:BOOL=OFF
USE_JPEGLS:BOOL=OFF
USE_OPENJPEG:BOOL=OFF
USE_STATIC_RUNTIME:BOOL=ON
USE_TURBOJPEG:BOOL=OFF
```

2. The make command provides far fewer options that cmake - it is really for development not deployment. You can build aarch64-darwin and  x86_64-darwin on a single Mac and use Lipo to create a universal binary. If you ask, I can send you the script that allows you to notarize the resulting binary (you will need an Apple Developer ID and generate an Apple App Specific password):

```
g++ -O3 -sectcreate __TEXT __info_plist Info.plist -I.  main_console.cpp nii_foreign.cpp nii_dicom.cpp jpg_0XC3.cpp ujpeg.cpp nifti1_io_core.cpp nii_ortho.cpp nii_dicom_batch.cpp  -o dcm2niixX86 -DmyDisableOpenJPEG -target x86_64-apple-macos10.12 -mmacosx-version-min=10.12
g++ -O3 -sectcreate __TEXT __info_plist Info.plist -I.  main_console.cpp nii_foreign.cpp nii_dicom.cpp jpg_0XC3.cpp ujpeg.cpp nifti1_io_core.cpp nii_ortho.cpp nii_dicom_batch.cpp  -o dcm2niixARM -DmyDisableOpenJPEG -target arm64-apple-macos11 -mmacosx-version-min=11.0
# Create the universal binary.
strip ./dcm2niixARM; strip ./dcm2niixX86
lipo -create -output ${APP_NAME} dcm2niixARM dcm2niixX86
```
