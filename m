From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jazz2: init at 1.8.0
Date: Wed, 01 Feb 2023 00:45:05 +0000
Message-ID: <212426.c1411278386@nixpkgs.nixlore.dev>
In-Reply-To: <212426@nixpkgs.nixlore.dev>
References: <212426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212426#issuecomment-1411278386
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds, but doesn't work for me with nixpkgs-review:
```
[nix-shell:~/.cache/nixpkgs-review/pr-212426]$ ./results/jazz2/bin/jazz2
void nCine::StandardFile::OpenStream(nCine::FileAccessMode) -> Cannot open the file "/home/msm/.config/Jazz² Resurrection/Jazz2.config"
void nCine::StandardFile::OpenStream(nCine::FileAccessMode) -> Cannot open the file "Content/Translations/en-us.mo"
void nCine::StandardFile::OpenStream(nCine::FileAccessMode) -> Cannot open the file "Cache/Translations/en-us.mo"
void nCine::MainApplication::init(std::unique_ptr<nCine::IAppEventHandler> (*)(), int, char**) -> IAppEventHandler::OnPreInit() invoked
void nCine::JoyMapping::init(const nCine::IInputManager*) -> Parsed 349 strings for 349 mappings
void nCine::Application::initCommon() -> Jazz² Resurrection v1.6.0 initializing...
void nCine::GfxCapabilities::logGLInfo() const -> --- OpenGL device info ---
void nCine::GfxCapabilities::logGLInfo() const -> Vendor: Intel
void nCine::GfxCapabilities::logGLInfo() const -> Renderer: Mesa Intel(R) UHD Graphics (CML GT2)
void nCine::GfxCapabilities::logGLInfo() const -> OpenGL Version: 4.6 (Core Profile) Mesa 22.0.4
void nCine::GfxCapabilities::logGLInfo() const -> GLSL Version: 4.60
void nCine::GfxCapabilities::logGLCaps() const -> --- OpenGL device capabilities ---
void nCine::GfxCapabilities::logGLCaps() const -> GL_MAX_TEXTURE_SIZE: 16384
void nCine::GfxCapabilities::logGLCaps() const -> GL_MAX_TEXTURE_IMAGE_UNITS: 32
void nCine::GfxCapabilities::logGLCaps() const -> GL_MAX_UNIFORM_BLOCK_SIZE: 65536
void nCine::GfxCapabilities::logGLCaps() const -> GL_MAX_UNIFORM_BUFFER_BINDINGS: 90
void nCine::GfxCapabilities::logGLCaps() const -> GL_MAX_VERTEX_UNIFORM_BLOCKS: 15
void nCine::GfxCapabilities::logGLCaps() const -> GL_MAX_FRAGMENT_UNIFORM_BLOCKS: 15
void nCine::GfxCapabilities::logGLCaps() const -> GL_UNIFORM_BUFFER_OFFSET_ALIGNMENT: 32
void nCine::GfxCapabilities::logGLCaps() const -> GL_MAX_VERTEX_ATTRIB_STRIDE: 2048
void nCine::GfxCapabilities::logGLCaps() const -> GL_MAX_COLOR_ATTACHMENTS: 8
void nCine::GfxCapabilities::logGLCaps() const -> ---
void nCine::GfxCapabilities::logGLCaps() const -> GL_KHR_debug: 1
void nCine::GfxCapabilities::logGLCaps() const -> GL_ARB_texture_storage: 1
void nCine::GfxCapabilities::logGLCaps() const -> GL_EXT_texture_compression_s3tc: 1
void nCine::GfxCapabilities::logGLCaps() const -> GL_OES_compressed_ETC1_RGB8_texture: 0
void nCine::GfxCapabilities::logGLCaps() const -> GL_AMD_compressed_ATC_texture: 0
void nCine::GfxCapabilities::logGLCaps() const -> GL_IMG_texture_compression_pvrtc: 0
void nCine::GfxCapabilities::logGLCaps() const -> GL_KHR_texture_compression_astc_ldr: 1
void nCine::GfxCapabilities::logGLCaps() const -> ---
static void nCine::RenderResources::create() -> Creating rendering resources...
static void nCine::RenderResources::create() -> Rendering resources created
void nCine::Application::initCommon() -> Application initialized
void nCine::StandardFile::OpenStream(nCine::FileAccessMode) -> Cannot open the file "Cache/Animations/cache.index"
void GameEventHandler::RefreshCache() -> Cannot open "./Source/Anims.j2a" file! Make sure Jazz Jackrabbit 2 files are present in "Source/" directory.
virtual void GameEventHandler::OnInit() -> Rendering resolution: 720x405
void nCine::Application::initCommon() -> IAppEventHandler::OnInit() invoked
virtual void GameEventHandler::OnResizeWindow(int, int) -> Rendering resolution: 1920x1037
void nCine::StandardFile::OpenStream(nCine::FileAccessMode) -> Cannot open the file "Cache/Tilesets/easter99.j2t"
void nCine::StandardFile::OpenStream(nCine::FileAccessMode) -> Cannot open the file "Cache/Tilesets/carrot1.j2t"
void nCine::StandardFile::OpenStream(nCine::FileAccessMode) -> Cannot open the file "Cache/Tilesets/diam2.j2t"
void nCine::StandardFile::OpenStream(nCine::FileAccessMode) -> Cannot open the file "Content/Metadata/UI/MainMenu.res"
void nCine::StandardFile::OpenStream(nCine::FileAccessMode) -> Cannot open the file "Content/Animations/UI/font_small.png.font"
void nCine::StandardFile::OpenStream(nCine::FileAccessMode) -> Cannot open the file "Content/Animations/UI/font_medium.png.font"
Segmentation fault (core dumped)
```
This is probably related to the `/var/run/current-system` issue?
