From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authenticator: init at 4.0.3
Date: Mon, 03 May 2021 14:21:27 +0000
Message-ID: <121542.c831291930@nixpkgs.nixlore.dev>
In-Reply-To: <121542@nixpkgs.nixlore.dev>
References: <121542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121542#issuecomment-831291930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the camera I have the following problem:
```
** (authenticator:3024): CRITICAL **: 16:17:46.544: gst_gl_upload_perform_with_buffer: assertion 'GST_IS_BUFFER (buffer)' failed
 ERROR authenticator::widgets::camera > Error from Some(GString(Foreign(0x559d6ae4ef20, 79))): Failed to upload buffer (Some("../ext/gl/gstgluploadelement.c(307): gst_gl_upload_element_prepare_output_buffer (): /GstPipeline:camera/GstGLSinkBin:glsinkbin0/GstGLUploadElement:gluploadelement0"))
 ERROR authenticator::widgets::camera > Error from Some(GString(Foreign(0x559d695f2e30, 47))): Internal data stream error. (Some("../libs/gst/base/gstbasesrc.c(3127): gst_base_src_loop (): /GstPipeline:camera/GstPipeWireSrc:pipewiresrc0:\nstreaming stopped, reason error (-5)"))
 ERROR authenticator::widgets::camera > Error from Some(GString(Foreign(0x7f7470027b60, 35))): Internal data stream error. (Some("../plugins/elements/gstqueue.c(990): gst_queue_handle_sink_event (): /GstPipeline:camera/GstQueue:queue1:\nstreaming stopped, reason error (-5)"))
```
It shows one frame but then stops working. If that one frame shows a QR code, everything is fine.

I wanna try it on my PinePhone, this might just be an upstream issue. But I don't currently have access to it.
